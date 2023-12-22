From: "alinanorakari" <alinanorakari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.1.11 -> 0.1.17
Date: Fri, 22 Dec 2023 23:00:22 +0000
Message-ID: <275327.c1868119101@nixpkgs.nixlore.dev>
In-Reply-To: <275327@nixpkgs.nixlore.dev>
References: <275327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275327#issuecomment-1868119101
X-GitHub-Login: alinanorakari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is just that one weird test that tries to verify that the version 0.0.0, but appart from that it's just a simple version bump.

For the upcoming version that will be fixed on their end. In case you will be the one updating the package again keep in mind that your substitution of 0.0.0 can be removed.
