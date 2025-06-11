From: "SamueleFacenda" <SamueleFacenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-plugin (github-copilot)
Date: Wed, 11 Jun 2025 10:41:06 +0000
Message-ID: <400317.c2962170189@nixpkgs.nixlore.dev>
In-Reply-To: <400317@nixpkgs.nixlore.dev>
References: <400317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400317#issuecomment-2962170189
X-GitHub-Login: SamueleFacenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbek use it like this:
```
jetbrains.plugins.addPlugins jetbrains.idea-ultimate [
    jetbrains.plugins.github-copilot-fixed
    "python"
    "ide-features-trainer"
    "ideavim"
    "nixidea"
]
```
