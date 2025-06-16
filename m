From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Mon, 16 Jun 2025 13:35:38 +0000
Message-ID: <409083.c2976690610@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#issuecomment-2976690610
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hsjobeki agreed, the trick here would be to allow gradually migrating to an explicit TOC (splitting implicitly by chapter or section if not otherwise specified). @adfaure apart from implementation details the main gap is to keep rendering a single page by default, and add redirects in the split-page rendering in a way that doesn't break anyone's bookmarks. Once we finally swap the entry point to the split page rendering, with JS enabled people should still find the content they expect.
