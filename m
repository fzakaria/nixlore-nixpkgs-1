From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift for aarch64
Date: Mon, 18 Mar 2024 11:08:27 +0000
Message-ID: <295322.c2003622988@nixpkgs.nixlore.dev>
In-Reply-To: <295322@nixpkgs.nixlore.dev>
References: <295322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295322#issuecomment-2003622988
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  all downstream packages are still broken

Actually, it seems only dark-mode-notify is broken, others seem fine. Probably because it uses Cocoa or disables sandbox. I don't know for sure.
