From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: 3.9 -> 3.10
Date: Mon, 19 May 2025 10:30:43 +0000
Message-ID: <408647.c2890506437@nixpkgs.nixlore.dev>
In-Reply-To: <408647@nixpkgs.nixlore.dev>
References: <408647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408647#issuecomment-2890506437
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service is currently broken due to a needed pydantic-upgrade which will be backported after 25.05 release. See i.e. https://github.com/NixOS/nixpkgs/issues/401010
