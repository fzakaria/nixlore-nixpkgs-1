From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Sat, 04 May 2024 07:43:01 +0000
Message-ID: <307731.c2094066643@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2094066643
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to understand what's going on. Ideally, the activation script should understand what aliases are, so we don't need to deviate from how this is called on other distros to workaround bugs in our activation script.

As initially wrote, I propose we write a VM test with 2 specializations, testing switching back and forth, and ensure it keeps the old implementation running in both cases. That should allow testing out the behavior, ideally fixing the activation script.
