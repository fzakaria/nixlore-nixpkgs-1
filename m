From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Sat, 21 Jun 2025 09:02:01 +0000
Message-ID: <418140.c2993473358@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-2993473358
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some other examples of weirdness in the converter script:

- Mt: ssh-keyscan: `David Mazieres <Mt dm@lcs.mit.edu> wrote the initial version``
- -nosplit: ssh-agent: `-nosplit OpenSSH is a derivative of the original and free ssh 1.2.12 release by Tatu Ylonen .` (note the strange whitespace throughout, too: `Aaron Campbell , Bob Beck , Markus Friedl , Niels Provos , Theo
 de Raadt`)
- Qq: ssh_config: `For example, Qq *.a.example.com:*.b.example.com`
- Some weird spacing in `moduli`: `A  second  primalitytesting`, `An  initial  candidategeneration pass`
