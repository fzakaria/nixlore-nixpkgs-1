From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Sat, 14 Dec 2024 20:24:28 +0000
Message-ID: <347825.c2543334468@nixpkgs.nixlore.dev>
In-Reply-To: <347825@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#issuecomment-2543334468
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nodejs 18 will be removed before the 25.05 release. Actual [recommends](https://actualbudget.org/docs/install/local) an LTS version, v20 is one.

Oh i see, I got the info from their Dockerfile which is still based on 18.
I've changed it to 20 now.
