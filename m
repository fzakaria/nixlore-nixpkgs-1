From: "cyrillzadra" <cyrillzadra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: improve runtime patching
Date: Thu, 09 May 2024 13:42:05 +0000
Message-ID: <310182.c2102688337@nixpkgs.nixlore.dev>
In-Reply-To: <310182@nixpkgs.nixlore.dev>
References: <310182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310182#issuecomment-2102688337
X-GitHub-Login: cyrillzadra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cyrillzadra Would you be so kind to share the json you got?

```
{
	"ID": "9c377965-fa0a-4871-94a3-6525a141a904",
	"Containers": 65,
	"ContainersRunning": 0,
	"ContainersPaused": 0,
	"ContainersStopped": 62,
	"Images": 112,
	"Driver": "overlay",
	"DriverStatus": [
		[
			"Supports d_type",
			"true"
		],
		[
			"Native Overlay Diff",
			"true"
		],
		[
			"Using metacopy",
			"false"
		],
		[
			"Supports shifting",
			"false"
		],
		[
			"Supports volatile",
			"true"
		],
		[
			"Backing Filesystem",
			"btrfs"
		]
	],
	"Plugins": {
		"Volume": [
			"local"
		],
		"Network": [
			"bridge",
			"macvlan",
			"ipvlan"
		],
		"Authorization": null,
		"Log": [
			"k8s-file",
			"none",
			"passthrough",
			"journald"
		]
	},
	"MemoryLimit": true,
	"SwapLimit": false,
	"CpuCfsPeriod": false,
	"CpuCfsQuota": false,
	"CPUShares": false,
	"CPUSet": false,
	"PidsLimit": true,
	"IPv4Forwarding": false,
	"BridgeNfIptables": false,
	"BridgeNfIp6tables": false,
	"Debug": false,
	"NFd": 11,
	"OomKillDisable": false,
	"NGoroutines": 13,
	"SystemTime": "2024-05-09T15:03:32.83130335+02:00",
	"LoggingDriver": "",
	"CgroupDriver": "systemd",
	"NEventsListener": 0,
	"KernelVersion": "6.6.30",
	"OperatingSystem": "nixos",
	"OSVersion": "24.05",
	"OSType": "linux",
	"Architecture": "amd64",
	"IndexServerAddress": "",
	"RegistryConfig": {
		"AllowNondistributableArtifactsCIDRs": [],
		"AllowNondistributableArtifactsHostnames": [],
		"InsecureRegistryCIDRs": [],
		"IndexConfigs": {},
		"Mirrors": []
	},
	"NCPU": 24,
	"MemTotal": 67282857984,
	"GenericResources": null,
	"DockerRootDir": "/home/user/.local/share/containers/storage",
	"HttpProxy": "",
	"HttpsProxy": "",
	"NoProxy": "",
	"Name": "nixos",
	"Labels": null,
	"ExperimentalBuild": true,
	"ServerVersion": "5.0.2",
	"Runtimes": {
		"crun": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/crun"
		},
		"crun-vm": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/crun-vm"
		},
		"crun-wasm": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/crun-wasm"
		},
		"kata": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/kata-runtime"
		},
		"krun": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/krun"
		},
		"ocijail": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/ocijail"
		},
		"runc": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/runc"
		},
		"runj": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/runj"
		},
		"runsc": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/runsc"
		},
		"youki": {
			"path": "/nix/store/nki3a4ym9nkaadbdwkns1h6ar9jcqgcj-podman-helper-binary-wrapper/bin/youki"
		}
	},
	"DefaultRuntime": "crun",
	"Swarm": {
		"NodeID": "",
		"NodeAddr": "",
		"LocalNodeState": "inactive",
		"ControlAvailable": false,
		"Error": "",
		"RemoteManagers": null
	},
	"LiveRestoreEnabled": false,
	"Isolation": "",
	"InitBinary": "",
	"ContainerdCommit": {
		"ID": "",
		"Expected": ""
	},
	"RuncCommit": {
		"ID": "",
		"Expected": ""
	},
	"InitCommit": {
		"ID": "",
		"Expected": ""
	},
	"SecurityOptions": [
		"name=seccomp,profile=default",
		"name=rootless"
	],
	"ProductLicense": "Apache-2.0",
	"CDISpecDirs": null,
	"Warnings": [],
	"BuildahVersion": "1.35.3",
	"CPURealtimePeriod": false,
	"CPURealtimeRuntime": false,
	"CgroupVersion": "2",
	"Rootless": true,
	"SwapFree": 0,
	"SwapTotal": 0,
	"Uptime": "23h 33m 51.00s (Approximately 0.96 days)"
}
```
