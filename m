From: "lxsameer" <lxsameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
Date: Thu, 30 May 2024 10:24:10 +0000
Message-ID: <315103.c2139246158@nixpkgs.nixlore.dev>
In-Reply-To: <315103@nixpkgs.nixlore.dev>
References: <315103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315103#issuecomment-2139246158
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. I created a derivation for the new firmware and used it. Now the firmware loads but as it said on the kernel bugzilla as well now there is another issue that needs a kernel patch. 

Just for search engines sake:

```
[   19.592665] Bluetooth: hci0: Execution of wmt command timed out
[   19.592684] Bluetooth: hci0: Failed to send wmt func ctrl (-110)
[   19.592692] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but not supported.
[   24.712662] Bluetooth: hci0: Failed to write uhw reg(-110)
[   29.832914] Bluetooth: hci0: Failed to read uhw reg(-110)
[   34.952893] Bluetooth: hci0: Failed to write uhw reg(-110)
[   40.072820] Bluetooth: hci0: Failed to write uhw reg(-110)
[   45.192617] Bluetooth: hci0: Failed to read uhw reg(-110)
[   50.312549] Bluetooth: hci0: Failed to write uhw reg(-110)
[   55.432598] Bluetooth: hci0: Failed to read uhw reg(-110)
[   60.552819] Bluetooth: hci0: Failed to write uhw reg(-110)
[   65.672662] Bluetooth: hci0: Failed to read uhw reg(-110)
[   70.792784] Bluetooth: hci0: Failed to read uhw reg(-110)
[   75.913388] Bluetooth: hci0: Failed to read uhw reg(-110)
```
