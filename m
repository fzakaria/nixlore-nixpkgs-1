From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: clean-up
Date: Fri, 23 May 2025 11:40:39 +0000
Message-ID: <410116.c2904152364@nixpkgs.nixlore.dev>
In-Reply-To: <410116@nixpkgs.nixlore.dev>
References: <410116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410116#issuecomment-2904152364
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just read through that issue about superfluous use of `finalAttrs`, and it seemed to mention that it could be used misleadingly to give the user the appearance of being able to override the `src` attributes, without actually allowing them to do so successfully. Is this a correct use of `finalAttrs`? Thanks for the cleanup!
