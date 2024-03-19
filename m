From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Tue, 19 Mar 2024 05:51:26 +0000
Message-ID: <293730.c2005831997@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-2005831997
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - The app cannot detect my speaker and microphone (so voice calling and notification sound don't work).

I have pushed a new commit to resolve this. For this commit to work, you need to make sure your system either:
- Use `PipeWire` with [PulseAudio support](https://search.nixos.org/options?channel=unstable&show=services.pipewire.pulse.enable&from=0&size=50&sort=relevance&type=packages&query=pipewire+pulse) enabled.
- Or `PulseAudio`.
