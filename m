From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 04 Mar 2024 18:25:42 +0000
Message-ID: <284010.c1977200868@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1977200868
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The building process finished without problems, and a window was displayed when running the `Zed` command. But it gets unresponsive while giving the following error:
```log
[2024-03-04T19:18:19+01:00 ERROR fs] watch path does not exist: /home/$USER/.config/zed/settings.json
[2024-03-04T19:18:19+01:00 ERROR fs] watch path does not exist: /home/$USER/.config/zed/keymap.json
[2024-03-04T19:18:19+01:00 ERROR util] crates/settings/src/settings_file.rs:76: EOF while parsing a value at line 1 column 0
[2024-03-04T19:18:19+01:00 ERROR util] crates/zed/src/zed.rs:555: EOF while parsing a value at line 1 column 0
[2024-03-04T19:18:19+01:00 ERROR fs] watch path does not exist: /home/$USER/.config/zed/tasks.json
[2024-03-04T19:18:34+01:00 ERROR util] /build/source/crates/settings/src/settings_file.rs:135: Failed to write settings to file "/home/$USER/.config/zed/settings.json"

Caused by:
    0: failed to persist temporary file: Invalid cross-device link (os error 18)
    1: Invalid cross-device link (os error 18)
```
The last error keeps repeating.

And would it be possible tho have the linked binary in lower case for linux? Or would zed-industries be responsible for that?
