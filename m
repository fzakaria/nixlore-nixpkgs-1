From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Fri, 09 May 2025 11:56:51 +0000
Message-ID: <405548.r2828003785@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#pullrequestreview-2828003785
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, welcome to nixpkgs and thanks you for your awesome work!

Theses two change request apply to all the derivation in order to follow current `buildPython{Application,Package}` standards, sorry this is quite some changes to do.
Lets also make sure we can importa theses packages using `pyrhonImportsCheck`!
