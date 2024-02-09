From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.47.0 -> 1.48.0
Date: Fri, 09 Feb 2024 09:16:32 +0000
Message-ID: <287226.c1935575858@nixpkgs.nixlore.dev>
In-Reply-To: <287226@nixpkgs.nixlore.dev>
References: <287226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287226#issuecomment-1935575858
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it's because the whole build runs in a sandbox that already does have some priorities set up, and that breaks some assumptions of the test.
