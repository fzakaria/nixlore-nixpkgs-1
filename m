From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 10:34:27 +0000
Message-ID: <266635.c1840477439@nixpkgs.nixlore.dev>
In-Reply-To: <266635@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#issuecomment-1840477439
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see sphinx is included, but not html docs are produced. Is sphinx strictly neccesary?

Sphinx is used for generating the man pages, see
https://github.com/rpm-software-management/dnf/blob/cb54681d17cbd83e28261b1481e4945d2b7f494c/doc/CMakeLists.txt#L15-L18
