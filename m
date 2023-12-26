From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.1 -> 2.0.3
Date: Tue, 26 Dec 2023 19:34:25 +0000
Message-ID: <276631.c1869735428@nixpkgs.nixlore.dev>
In-Reply-To: <276631@nixpkgs.nixlore.dev>
References: <276631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276631#issuecomment-1869735428
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diff, I haven't found anything related to CMake R. The only change to CMake files is checking gcc version for filesystem support.
