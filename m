From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 05:48:38 +0000
Message-ID: <330917.r2206696240@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#pullrequestreview-2206696240
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a good idea to add a bool as well to identify the cachy kernel like what we have for zen kernels, `isZen`
