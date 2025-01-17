From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Fri, 17 Jan 2025 08:47:44 +0000
Message-ID: <357554.c2597721688@nixpkgs.nixlore.dev>
In-Reply-To: <357554@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#issuecomment-2597721688
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this usually done?

Usually we would add `pythonRelaxDeps = [ "argh" ];` and check if it works with our argh version.
