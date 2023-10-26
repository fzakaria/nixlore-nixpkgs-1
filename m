From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages should have to opt-into target sensitivity
Date: Thu, 26 Oct 2023 19:45:09 +0000
Message-ID: <263640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263640
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless you set some sort of special field consenting to craziness, you shouldn't get to see `targetPlatform`, *and* you shouldn't get to see any other package which sees `targetPlatform`.

It's very important this is opt-in rather than opt-out.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263640
