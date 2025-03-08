From: "sgvictorino" <sgvictorino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 18:03:42 +0000
Message-ID: <388091.rc1986126390@nixpkgs.nixlore.dev>
In-Reply-To: <388091.rc1986072097@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.rc1986072097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986126390
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308180342.7Lu-QuNw1CUmqpQmslVDDbApOkhezsmon1Y7hT2LyZg@z>

> diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://leancrypto.org/";
> +    description = "Lean cryptographic library usable for bare-metal environments";
> +    license =
> +      with lib.licenses;
> +      [
> +        gpl2Plus

There's [some GPL-2.0-or-later code](https://github.com/smuellerDD/leancrypto/blob/8920e81b57504bf7504238bcb148f4abc12ae39b/LICENSE#L321-L344), which [is compatible with Apache under the GPLv3](https://www.gnu.org/licenses/license-list.html#apache2).
