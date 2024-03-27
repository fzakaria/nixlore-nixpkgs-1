From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: init at 0.7.22
Date: Wed, 27 Mar 2024 18:42:52 +0000
Message-ID: <299465.c2023697557@nixpkgs.nixlore.dev>
In-Reply-To: <299465@nixpkgs.nixlore.dev>
References: <299465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299465#issuecomment-2023697557
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange. The buildPhase is not meant to populate the installation dir.
What the buildPhase is doing?

Can you show the log?
