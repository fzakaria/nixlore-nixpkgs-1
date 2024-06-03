From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Mon, 03 Jun 2024 12:22:48 +0000
Message-ID: <316496.c2145064880@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#issuecomment-2145064880
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you need to force push for rebasing, since it changes the history. It's better to make your PR draft temporarily in case something went wrong, to not ping many people.

Btw. since this is a cups driver, shouldn't its name start with cups- as is the case for other cups drivers?
