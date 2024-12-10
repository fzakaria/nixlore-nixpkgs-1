From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris cursor bug
Date: Tue, 10 Dec 2024 16:37:09 +0000
Message-ID: <320175.c2532239221@nixpkgs.nixlore.dev>
In-Reply-To: <320175@nixpkgs.nixlore.dev>
References: <320175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320175#issuecomment-2532239221
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was caused by an incomplete xorg inside the Lutris FHS. A fix for this was merged earlier this year and everything is working as expected right now using the latest versions.
