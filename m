From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Emacs_Magit_doesn=E2=80=99t_work_on_23.11?=
Date: Fri, 08 Dec 2023 12:10:03 +0000
Message-ID: <272019.c1847067772@nixpkgs.nixlore.dev>
In-Reply-To: <272019@nixpkgs.nixlore.dev>
References: <272019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272019#issuecomment-1847067772
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the error here - with the same seq-keep error message.

@Atemu try to call it with `M-:` then `(require 'magit)` and finally `M-x magit`.
