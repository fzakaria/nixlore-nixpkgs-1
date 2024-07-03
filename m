From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Wed, 03 Jul 2024 04:06:32 +0000
Message-ID: <321015.c2205057032@nixpkgs.nixlore.dev>
In-Reply-To: <321015@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#issuecomment-2205057032
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did another test. WiVRn is definitely choppy, but it works.

Stuff that doesn't work:

- Root permission prompts for adding capabilities
- WiVRn installation through Envision (`adb install ~/.cache/envision/wivrn.apk` works fine)

Neither of those are trivial to troubleshoot. I would be happy with the package being merged as-is.
