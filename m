From: "batou069" <batou069@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gemini-cli-nightly: init at 0.1.9-unstable-2025-07-08
Date: Thu, 10 Jul 2025 07:50:38 +0000
Message-ID: <423498.c3056137304@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498#issuecomment-3056137304
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need, `stdenv` only uses Bash, which supports this kinda expansion

i tried it and it didnt rebuild, the change is necessary, copilot agreed :)
