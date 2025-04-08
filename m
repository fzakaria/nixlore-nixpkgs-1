From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Tue, 08 Apr 2025 09:18:30 +0000
Message-ID: <387022.c2785786164@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2785786164
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made enabledProviders empty by default and this works
`nix-shell -I nixpkgs=. -p "(let pkgs = import <nixpkgs> {}; in ( pkgs.apache-airflow.pythonPackages.apache-airflow.override { enabledProviders = [ \"amazon\" ]; } ))"`
