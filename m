From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Mon, 28 Oct 2024 15:04:11 +0000
Message-ID: <349470.c2441847471@nixpkgs.nixlore.dev>
In-Reply-To: <349470@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#issuecomment-2441847471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before we merge, I want to take another look at https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817953970 because I think if the source variant is buggy, we should not package it and if it isn't then we don't need the binary variant. If theoretical something could not work but in practice it does, I think we should drop the binary package.
