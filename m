From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] nixosTests.{lomiri-camera-app,morph-browser,teleports}: Fix OCR
Date: Sat, 28 Jun 2025 09:49:59 +0000
Message-ID: <416106.c3015150565@nixpkgs.nixlore.dev>
In-Reply-To: <416106@nixpkgs.nixlore.dev>
References: <416106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416106#issuecomment-3015150565
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/pull/407601#issuecomment-2966050748 it's unclear whether the tests passed for aarch64-linux on master. Thus shouldn't be a blocker here, either.

(But note: They don't: https://logs.ofborg.org/?key=nixos/nixpkgs.416106&attempt_id=9d729a08-1914-4172-beb1-8524bff9008c)
