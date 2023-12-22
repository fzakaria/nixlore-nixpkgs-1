From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Allow overriding ollama's llama-cpp version
Date: Fri, 22 Dec 2023 00:51:48 +0000
Message-ID: <275930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275930
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be ideal to have an 'escape-hatch' for using `nixpkgs` `ollama`, but with custom `llama-cpp` versions via `.override`. As it stands, you're forced to use an overlay, which can be bad ergonomics for many applications.

@dit7ya @elohmeier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275930
