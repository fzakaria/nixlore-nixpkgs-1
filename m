From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 0.9.2 -> 0.10.0, python3Packages.sqlglot:20.9.0 -> 21.1, duckdb-engine: 0.9.2 -> 0.11.1
Date: Thu, 15 Feb 2024 23:23:35 +0000
Message-ID: <288913.c1947500856@nixpkgs.nixlore.dev>
In-Reply-To: <288913@nixpkgs.nixlore.dev>
References: <288913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288913#issuecomment-1947500856
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

last couple of pushes were to get unit tests running on duckdb aarch64 to run as they were being skipped ([log](https://logs.ofborg.org/?attempt_id=6baeeab6-eb66-4f23-bc87-5109e799c267&key=nixos%2Fnixpkgs.288913) search for 'No tests ran') for some months. As seen from the most recent aarch64-linux [log](https://logs.ofborg.org/?key=nixos/nixpkgs.288913&attempt_id=4c484425-472f-4820-b513-5effe0d0e319) they are now working again.
