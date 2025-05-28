From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: make error message on broken redirects less verbose
Date: Wed, 28 May 2025 19:01:02 +0000
Message-ID: <410219.c2917328557@nixpkgs.nixlore.dev>
In-Reply-To: <410219@nixpkgs.nixlore.dev>
References: <410219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410219#issuecomment-2917328557
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did think about some automation. It simply proved to be difficult to programmatically grasp the changes that need to be done in the redirects.json without traversing the Git tree IIRC. Perhaps there's a simpler way to do this.
