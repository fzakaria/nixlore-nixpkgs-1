From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] electron_31-bin: mark as insecure because it's EOL, electron-source.electron_31: remove as it's EOL
Date: Thu, 16 Jan 2025 18:14:18 +0000
Message-ID: <374318.c2596395468@nixpkgs.nixlore.dev>
In-Reply-To: <374318@nixpkgs.nixlore.dev>
References: <374318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374318#issuecomment-2596395468
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Affected packages:

- [ ] `feishin` (@onny, @jlbribeiro)
- [ ] `webcord-vencord` (@FlafyDev, @NotAShelf)
- [ ] `zap-chip` (@symphorien)

For more context see #374318.

- For `fenshin`, upstream was notified and nixpkgs not bumped (users have to opt-into the EOL `electron_31`)
- `webcord-vencord` will be fixed in `unstable` and then backported, as per https://github.com/NixOS/nixpkgs/pull/371819#issuecomment-2595970284
- `zap-chip` maintainer is not responding (users have to opt-into the EOL `electron_31`)
