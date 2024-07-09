From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcgiwrap: add option migration instruction errors
Date: Tue, 09 Jul 2024 12:27:38 +0000
Message-ID: <324923.r2166173029@nixpkgs.nixlore.dev>
In-Reply-To: <324923@nixpkgs.nixlore.dev>
References: <324923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324923#pullrequestreview-2166173029
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you very much!

I'm now getting a sensible error message from my old config.

I still don't love that that we have to immedately remove the old options, instead of deprecating or blacklisting them - especially because they weren't inherently unsafe, and could be configured in a safe manner - still, from where we are, this is a definite improvement:

I agree moving this into `.instances` is the correct move here, because it 

- leaves room for any options that we might want to have with all fcgiwrap instances, if the need for such arises
- leaves room for someone to add back the removed options, without breaking NixOS - included services.

So, again, thank your very much for the quick response!

Reviewed-by: bendlas <bendlas@users.noreply.github.com>
