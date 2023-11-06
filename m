From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connexion: 2.14.2 -> 3.0.1
Date: Mon, 06 Nov 2023 00:19:50 +0000
Message-ID: <262544.c1793898490@nixpkgs.nixlore.dev>
In-Reply-To: <262544@nixpkgs.nixlore.dev>
References: <262544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262544#issuecomment-1793898490
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apache-airflow> ModuleNotFoundError: No module named 'connexion.decorators.validation'

What is needed is a flask pin on airflow.

Result of `nixpkgs-review pr 262544` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- apache-airflow
- apache-airflow.dist

  8 packages built:

- python310Packages.connexion
- python310Packages.connexion.dist
- python310Packages.py-swagger-ui
- python310Packages.py-swagger-ui.dist
- python311Packages.connexion
- python311Packages.connexion.dist
- python311Packages.py-swagger-ui
- python311Packages.py-swagger-ui.dist
