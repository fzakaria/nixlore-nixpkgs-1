From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: labwc-tweaks Error opening file: No such file or directory
Date: Tue, 09 Jan 2024 12:34:45 +0000
Message-ID: <279659.c1882993077@nixpkgs.nixlore.dev>
In-Reply-To: <279659@nixpkgs.nixlore.dev>
References: <279659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279659#issuecomment-1882993077
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue might be related to this hard coded path: https://github.com/labwc/labwc-tweaks/blob/1604f64cc62e4800ee04a6e1c323a48ee8140d83/stack-lang.c#L99
> 
> it seems like that xkeyboard_config provides this file

Until recently the keyboard related files were available in `/run/current-system/sw`.

Fixed in https://github.com/NixOS/nixpkgs/pull/278985
