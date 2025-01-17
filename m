From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.manubulon-snmp-plugins: use versionCheckHook
Date: Fri, 17 Jan 2025 01:15:50 +0000
Message-ID: <361091.c2597230926@nixpkgs.nixlore.dev>
In-Reply-To: <361091@nixpkgs.nixlore.dev>
References: <361091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361091#issuecomment-2597230926
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361091`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nagiosPlugins.manubulon-snmp-plugins
```
Crypt-DES> DES.xs:39:17: error: implicit declaration of function 'perl_des_expand_key'; did you mean '_des_expand_key'? [-Wimplicit-function-declaration]
Crypt-DES>    39 |                 perl_des_expand_key((i8 *)key, ks);
Crypt-DES>       |                 ^~~~~~~~~~~~~~~~~~~
Crypt-DES>       |                 _des_expand_key
Crypt-DES> DES.xs: In function 'XS_Crypt__DES_crypt':
Crypt-DES> DES.xs:69:17: error: implicit declaration of function 'perl_des_crypt'; did you mean '_des_crypt'? [-Wimplicit-function-declaration]
Crypt-DES>    69 |                 perl_des_crypt(input, SvGROW(output, output_len), (i32 *)ks, enc_flag);
Crypt-DES>       |                 ^~~~~~~~~~~~~~
Crypt-DES>       |                 _des_crypt
```
