From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyway: 9.22.3 -> 10.20.1
Date: Mon, 28 Oct 2024 07:32:20 +0000
Message-ID: <346911.r2398148988@nixpkgs.nixlore.dev>
In-Reply-To: <346911@nixpkgs.nixlore.dev>
References: <346911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346911#pullrequestreview-2398148988
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check this first?

```
❯  flyway --version
WARNING: No locations configured and default location 'sql' not found.
ERROR: Directory for Java Migrations not found: /nix/store/4fga5dzq42l8r9w4djnxvm7j8ighyx2q-flyway-10.19.0/share/flyway/jars

```
