From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] {zfs,zfsUnstable}: 2.2.4 -> 2.2.5
Date: Tue, 03 Sep 2024 06:22:04 +0000
Message-ID: <339180.c2325692600@nixpkgs.nixlore.dev>
In-Reply-To: <339180@nixpkgs.nixlore.dev>
References: <339180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339180#issuecomment-2325692600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this was introduced by the bump:

```
error: builder for '/nix/store/8wp2ksx8bnd5k4makzdwpdcmf4rviyj5-vm-test-run-zfs_unstable.drv' failed with exit code 1;
       last 10 log lines:
       > machine # [   12.761422] rpcd_winreg[996]:   Copyright Andrew Tridgell and the Samba Team 1992-2024
       > machine # tstream_smbXcli_np_destructor: cli_close failed on pipe srvsvc. Error was NT_STATUS_INVALID_NETWORK_RESPONSE
       > machine # cli_rpc_pipe_open_noauth: rpc_pipe_bind for pipe srvsvc failed with error NT_STATUS_IO_TIMEOUT
       > machine: output:
       > Test "sharesmb works" failed with error: "command `smbclient -gNL localhost | grep rpool_shared_smb` failed (exit code 1)"
       > cleanup
       > kill machine (pid 47)
       > qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/3wb0055984n2whn449hywsl4ag9gcjir-python3-3.11.9/bin/python3.11)
       > (finished: cleanup, in 0.04 seconds)
       > kill vlan (pid 7)
       For full logs, run 'nix-store -l /nix/store/8wp2ksx8bnd5k4makzdwpdcmf4rviyj5-vm-test-run-zfs_unstable.drv'.
```
