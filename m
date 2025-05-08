From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: Add mdns lib depencency
Date: Thu, 08 May 2025 07:54:09 +0000
Message-ID: <404241.c2862118933@nixpkgs.nixlore.dev>
In-Reply-To: <404241@nixpkgs.nixlore.dev>
References: <404241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404241#issuecomment-2862118933
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But with it turned on, discovery works just fine, even when I remove the `mdns` package from `buildInputs`.

You're right, thanks! I will just close this PR as the duplicate one doesn't include this build input and implements other build flags as well.
