From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Wed, 22 Jan 2025 20:35:12 +0000
Message-ID: <373461.r2568216721@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#pullrequestreview-2568216721
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package compiles fine on my device. I'm just not sure about building the web viewer as a default. I think it would be better to have it as a separate package `rerun_webviewer` instead or something. That would hide the complexity for everyday users and add discoverability through the nixpkgs search.

Anyways, if SomeoneSerge approves I won't block it because of this.
