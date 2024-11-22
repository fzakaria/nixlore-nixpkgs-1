From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/tauri: use tauri 2.0 dependencies & new darwin SDK pattern in example
Date: Fri, 22 Nov 2024 14:33:10 +0000
Message-ID: <357148.c2493900349@nixpkgs.nixlore.dev>
In-Reply-To: <357148@nixpkgs.nixlore.dev>
References: <357148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357148#issuecomment-2493900349
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And BTW, should also mention that libayatana-appindicator or libappindicator is required on Linux if the app has the `tray-icon` feature enabled (see https://github.com/tauri-apps/tauri/blob/f884bae75b3ad8f8debfd29bb05ac9cbc9748c89/crates/tauri-cli/src/interface/rust.rs#L1242-L1267), otherwise the build would die with a hard crash; it also needs to be added to the LD_LIBRARY_PATH of the executable
