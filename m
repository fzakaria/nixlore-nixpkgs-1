From: "ed-aka-yaboi" <ed-aka-yaboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_draft:_make_pdm_build_on_mac_by_adding_the_pyth?= =?utf-8?q?on_package_'first'_as_a_build=E2=80=A6?=
Date: Mon, 20 Nov 2023 11:50:53 +0000
Message-ID: <268692.c1818905859@nixpkgs.nixlore.dev>
In-Reply-To: <268692@nixpkgs.nixlore.dev>
References: <268692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268692#issuecomment-1818905859
X-GitHub-Login: ed-aka-yaboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft as I've just verified that the python pdm pulls in is lacking virtualenv (so you can't use pdm the resulting `bin` output as expected.
