From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuberite: init at 0-unstable-2024-09-08
Date: Sat, 14 Dec 2024 06:00:20 +0000
Message-ID: <343336.c2542842325@nixpkgs.nixlore.dev>
In-Reply-To: <343336@nixpkgs.nixlore.dev>
References: <343336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343336#issuecomment-2542842325
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so they are all useful to the end user? If they are only used during testing you could remove them in postCheck or preInstall.
