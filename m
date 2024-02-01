From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cobang
Date: Thu, 01 Feb 2024 12:15:16 +0000
Message-ID: <285482.c1921193031@nixpkgs.nixlore.dev>
In-Reply-To: <285482@nixpkgs.nixlore.dev>
References: <285482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285482#issuecomment-1921193031
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the logs, the component that is not building is `python3Packages.kiss-headers`. This is being fixed on #285534
