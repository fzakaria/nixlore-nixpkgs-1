From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Sun, 11 Feb 2024 17:40:55 +0000
Message-ID: <287633.c1937819403@nixpkgs.nixlore.dev>
In-Reply-To: <287633@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#issuecomment-1937819403
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but maybe `environment` or `environmentVariables` is better?

In NixOS we have `environment.variables`. The `.` is a bit unfortunate, because in normal use (not in an option) we just want a single identifier. That would be `environmentVariables`. I'd like that name.
