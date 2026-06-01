From: "arthurrump" <arthurrump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network stopped working after switching from unstable to 23.11
Date: Mon, 01 Jun 2026 16:03:32 +0000
Message-ID: <287207.c4594321851@nixpkgs.nixlore.dev>
In-Reply-To: <287207@nixpkgs.nixlore.dev>
References: <287207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287207#issuecomment-4594321851
X-GitHub-Login: arthurrump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this issue after upgrading from 25.11 to 26.05. Rollback did indeed not work, and I spent a few hours trying to make configuration changes through a live-rescue disk (because I have things that don't rebuild without an internet connection) and found mullvad as the culprit. And only then did I find this issue, searching for known issues with mullvad explicitly.

Maybe repeating the errors helps others to find this issue:

Destination Port Unreachable
ping: sendmsg: Operation not permitted
