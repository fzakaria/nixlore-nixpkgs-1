From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] normcap: 0.4.4 -> 0.5.4
Date: Tue, 09 Jan 2024 19:33:10 +0000
Message-ID: <275063.c1883659342@nixpkgs.nixlore.dev>
In-Reply-To: <275063@nixpkgs.nixlore.dev>
References: <275063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275063#issuecomment-1883659342
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, that's weird. On _another_ machine I just got this build error and after checking it now doesn't build on the aforementioned machines anymore:
> 
> ```
> Extension modules: xxsubtype, shiboken6.Shiboken, PySide6.QtCore, PySide6.QtGui, PySide6.QtWidgets, PySide6.QtNetwork, PySide6.QtDBus, PySide6.QtTest (total: 8)
> /nix/store/dy3zdx1gvhvc6vv73axj8axm209nby7v-pytest-check-hook/nix-support/setup-hook: line 53:   571 Segmentation fault      (core dumped) /nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11 -m pytest -k "not test_wl_copy and not test_update_checker_triggers_checked_signal and not test_urls_reachable and not test_synchronized_capture" --ignore="tests/tests_gui/test_downloader.py" --ignore="tests/tests_gui/test_language_manager.py"
> /nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 1553: pop_var_context: head of shell_variables not a function context
> ```

Check the RAM consumed by other app. Try to disable multi-threading it can does this. Or try to have more swap.
