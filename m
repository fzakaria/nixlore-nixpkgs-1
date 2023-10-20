From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Fri, 20 Oct 2023 13:26:01 +0000
Message-ID: <262188.r1689968487@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#pullrequestreview-1689968487
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks!

I've left some comments.
Also, could you explain under what conditions `flutter build apk` should work now? It still fails and I assume it's because of the 3 environment variables not being set? `FLUTTER_HOME`, `FLUTTER_GRADLE_PROJECT_CACHE`, and `FLUTTER_GRADLE_PLUGIN_BUILDDIR`.
