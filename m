From: "B4ckBone" <B4ckBone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: xapi
Date: Fri, 21 Feb 2025 16:20:36 +0000
Message-ID: <383985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383985
X-GitHub-Login: B4ckBone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

I'm not actually sure if trying to package this is a good idea.
And might be covered in the Xen Orchestra Appliance request here:
https://github.com/NixOS/nixpkgs/issues/301991 
But here it is anyway.

xapi or xen-api or "xen api" is the required api for use with Xen Orchestra Appliance. 
To manage Xen HyperVisor Servers. XCP-ng and XenServer implement xapi for remote management and orchestration purposes. The xen api runs on the HyperVisor, while Xen Orchestra (Appliance) typically runs inside a VM or on an external host. 

If this would be implemented it would allow Xen Orchestra (compiled from sources or via purchase) to manage NixOS based Xen Hypervisor hosts.

### Upstream homepage

https://xapi-project.github.io/xen-api/overview.html

### Source URL

https://github.com/xapi-project/xen-api

### License

GNU Lesser General Public License version 2.1

### Platforms

x86_64-linux

### Additional context




### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383985
