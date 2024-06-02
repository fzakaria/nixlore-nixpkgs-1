From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqlBackup: use rsyncable compression
Date: Sun, 02 Jun 2024 13:17:29 +0000
Message-ID: <300201.c2143851083@nixpkgs.nixlore.dev>
In-Reply-To: <300201@nixpkgs.nixlore.dev>
References: <300201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300201#issuecomment-2143851083
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In CI, warnings are treated as errors. `lib.mdDoc` is now deprecated which will throw a warning, and it should be removed. `description` can just be the string itself. That *should* resolve the error.
