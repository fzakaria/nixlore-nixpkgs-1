From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] Backport Electron updates
Date: Tue, 09 Apr 2024 23:52:16 +0000
Message-ID: <302411.c2046213097@nixpkgs.nixlore.dev>
In-Reply-To: <302411@nixpkgs.nixlore.dev>
References: <302411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302411#issuecomment-2046213097
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want to build this on ofborg then please build the -bin variants explicitly since the source-built variants will time out anyways, and waste resources
