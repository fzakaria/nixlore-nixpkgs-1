From: "anatawa12" <anatawa12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: 1.8.2 -> 1.0.1
Date: Wed, 19 Feb 2025 12:00:35 +0000
Message-ID: <368786.c2668449024@nixpkgs.nixlore.dev>
In-Reply-To: <368786@nixpkgs.nixlore.dev>
References: <368786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368786#issuecomment-2668449024
X-GitHub-Login: anatawa12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message says no appimage is being built but updater artifacts are requested to built.
I think setting `bundle.createUpdaterArtifacts` to false with passing `-c '{"bundle":{"createUpdaterArtifacts":false}}'` to `tauri build` should help the error
