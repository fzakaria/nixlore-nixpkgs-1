From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Mon, 07 Oct 2024 21:20:10 +0000
Message-ID: <347160.c2397919070@nixpkgs.nixlore.dev>
In-Reply-To: <347160@nixpkgs.nixlore.dev>
References: <347160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347160#issuecomment-2397919070
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently uses JDK 22, which is in the process of being removed due to reaching the end‐of‐life of its upstream support. Do you know if Bisq 2 will work with JDK 21 (preferable as it’s an LTS release) or 23?
