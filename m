From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kaleido: init at 0.2.1
Date: Fri, 26 Jul 2024 06:04:18 +0000
Message-ID: <330071.c2252036625@nixpkgs.nixlore.dev>
In-Reply-To: <330071@nixpkgs.nixlore.dev>
References: <330071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330071#issuecomment-2252036625
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah i realized the whole executable part is missing now, not sure why setuptools reports nothing

Seems like it gets build with https://github.com/plotly/Kaleido/blob/master/repos/linux_scripts/build_kaleido
Using this Dockerfile https://github.com/plotly/Kaleido/blob/master/repos/linux_scripts/Dockerfile

I think building from source is not going to be the way to go
