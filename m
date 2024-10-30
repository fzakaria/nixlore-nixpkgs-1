From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Wed, 30 Oct 2024 07:42:55 +0000
Message-ID: <351868.c2446081399@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2446081399
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mlflow` can be fixed with `pythonRelaxDeps = [ "pyarrow" ];`
