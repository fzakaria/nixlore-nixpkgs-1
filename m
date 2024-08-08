From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 08 Aug 2024 12:49:52 +0000
Message-ID: <325541.c2275744050@nixpkgs.nixlore.dev>
In-Reply-To: <325541@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#issuecomment-2275744050
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Radvendii @GetPsyched @wegank I just reworked the systemd ordering in the latest commit, as I felt I could remove some redundant code here. Do you mind having another look at that change, to make sure I didn't do something weird there? Keep in mind Weblate is socket activated as is, though celery and the migrations run from boot.
