From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add doc output
Date: Fri, 20 Jun 2025 13:40:27 +0000
Message-ID: <417906.c2991695941@nixpkgs.nixlore.dev>
In-Reply-To: <417906@nixpkgs.nixlore.dev>
References: <417906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417906#issuecomment-2991695941
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be better to ignore `wiki/img` directory to reduce package size?
> It would be about 128KB I guess. 

This directory is already not included. Those files are Git LFS, which is not part of the `src`.
