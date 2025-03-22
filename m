From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.tensorboard: 2.18.0 -> 2.19.0
Date: Sat, 22 Mar 2025 00:12:39 +0000
Message-ID: <389472.r2707594691@nixpkgs.nixlore.dev>
In-Reply-To: <389472@nixpkgs.nixlore.dev>
References: <389472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389472#pullrequestreview-2707594691
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of dependencies seems to have deviated from what's recorded in the wheel:
```
Requires-Dist: absl-py>=0.4
Requires-Dist: grpcio>=1.48.2
Requires-Dist: markdown>=2.6.8
Requires-Dist: numpy>=1.12.0
Requires-Dist: packaging
Requires-Dist: protobuf!=4.24.0,>=3.19.6
Requires-Dist: setuptools>=41.0.0
Requires-Dist: six>1.9
Requires-Dist: tensorboard-data-server<0.8.0,>=0.7.0
Requires-Dist: werkzeug>=1.0.1
```
