From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: open_webui.apps.retrieval.utils cannot determine model snapshot
Date: Tue, 21 Oct 2025 06:09:28 +0000
Message-ID: <374047.c3424854413@nixpkgs.nixlore.dev>
In-Reply-To: <374047@nixpkgs.nixlore.dev>
References: <374047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374047#issuecomment-3424854413
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume something set `OFFLINE_MODE=true` for open-webui.  You could try to download the models manually and move them to the open-webui cache directory, e.g. as described in https://www.reddit.com/r/OpenWebUI/comments/1kg96iq/how_to_add_other_faster_whisper_models_to_offline/
