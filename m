From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-pipewire-audio-capture: 1.1.3 -> 1.1.5
Date: Fri, 02 Aug 2024 12:57:45 +0000
Message-ID: <328267.r2215530095@nixpkgs.nixlore.dev>
In-Reply-To: <328267@nixpkgs.nixlore.dev>
References: <328267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328267#pullrequestreview-2215530095
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Needs the following adding to `cmakeFlags`:

```
"-DCMAKE_INSTALL_LIBDIR=lib"
```

As a result of this commit upstream:

- https://github.com/dimtpap/obs-pipewire-audio-capture/commit/6750b73bb0ab70548640883b8ba48e01b52b072d
