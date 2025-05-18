From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Sun, 18 May 2025 06:39:27 +0000
Message-ID: <403938.c2888807450@nixpkgs.nixlore.dev>
In-Reply-To: <403938@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#issuecomment-2888807450
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the update I'm unable to lanch any bottle, any ideas ?
```
Traceback (most recent call last):
  File "/nix/store/32lhm54bdmacf5g7cc1ra6sh1k2pv4r3-bottles-unwrapped-51.21/share/bottles/bottles/frontend/views/list.py", line 116, in show_details
    self.window.page_details.view_preferences.update_combo_components()
  File "/nix/store/32lhm54bdmacf5g7cc1ra6sh1k2pv4r3-bottles-unwrapped-51.21/share/bottles/bottles/frontend/views/bottle_preferences.py", line 381, in update_combo_components
    self.combo_runner.handler_block_by_func(self.__set_runner)
TypeError: nothing connected to <bound method PreferencesView.__set_runner of <bottle_preferences.PreferencesView object at 0x7fbc2a2cc140 (DetailsPreferences at 0x21cbc220)>>
```
