From: "hazemtounsi" <hazemtounsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ami is not available in eu-west-1 for nixos-20.09
Date: Thu, 21 Mar 2024 15:54:42 +0000
Message-ID: <297750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297750
X-GitHub-Login: hazemtounsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. deploy instance using nixos-20.09 in eu-west-1 region
2. this error appear l"ist index out of range"


### Expected behavior
i see in the nixos-21.05 there was a change in the 20.09 ami can you also update it in nixos-20.09 branch: 
Old one:
 # 20.09.1632.a6a3a368dda
  "20.09".eu-west-1.hvm-ebs = "ami-01a79d5ce435f4db3";
  "20.09".eu-west-2.hvm-ebs = "ami-0cbe14f32904e6331";
  "20.09".eu-west-3.hvm-ebs = "ami-07f493412d6213de6";
  "20.09".eu-central-1.hvm-ebs = "ami-01d4a0c2248cbfe38";
  "20.09".eu-north-1.hvm-ebs = "ami-0003f54dd99d68e0f";
  "20.09".us-east-1.hvm-ebs = "ami-068a62d478710462d";
  "20.09".us-east-2.hvm-ebs = "ami-01ac677ff61399caa";
  "20.09".us-west-1.hvm-ebs = "ami-04befdb203b4b17f6";
  "20.09".us-west-2.hvm-ebs = "ami-0fb7bd4a43261c6b2";
  "20.09".ca-central-1.hvm-ebs = "ami-06d5ee429f153f856";
  "20.09".ap-southeast-1.hvm-ebs = "ami-0db0304e23c535b2a";
  "20.09".ap-southeast-2.hvm-ebs = "ami-045983c4db7e36447";
  "20.09".ap-northeast-1.hvm-ebs = "ami-0beb18d632cf64e5a";
  "20.09".ap-northeast-2.hvm-ebs = "ami-0dd0316af578862db";
  "20.09".ap-south-1.hvm-ebs = "ami-008d15ced81c88aed";
  "20.09".ap-east-1.hvm-ebs = "ami-071f49713f86ea965";
  "20.09".sa-east-1.hvm-ebs = "ami-05ded1ae35209b5a8";


New one :
  # 20.09.2016.19db3e5ea27
  "20.09".eu-west-1.hvm-ebs = "ami-0057cb7d614329fa2";
  "20.09".eu-west-2.hvm-ebs = "ami-0d46f16e0bb0ec8fd";
  "20.09".eu-west-3.hvm-ebs = "ami-0e8985c3ea42f87fe";
  "20.09".eu-central-1.hvm-ebs = "ami-0eed77c38432886d2";
  "20.09".eu-north-1.hvm-ebs = "ami-0be5bcadd632bea14";
  "20.09".us-east-1.hvm-ebs = "ami-0a2cce52b42daccc8";
  "20.09".us-east-2.hvm-ebs = "ami-09378bf487b07a4d8";
  "20.09".us-west-1.hvm-ebs = "ami-09b4337b2a9e77485";
  "20.09".us-west-2.hvm-ebs = "ami-081d3bb5fbee0a1ac";
  "20.09".ca-central-1.hvm-ebs = "ami-020c24c6c607e7ac7";
  "20.09".ap-southeast-1.hvm-ebs = "ami-08f648d5db009e67d";
  "20.09".ap-southeast-2.hvm-ebs = "ami-0be390efaccbd40f9";
  "20.09".ap-northeast-1.hvm-ebs = "ami-0c3311601cbe8f927";
  "20.09".ap-northeast-2.hvm-ebs = "ami-0020146701f4d56cf";
  "20.09".ap-south-1.hvm-ebs = "ami-0117e2bd876bb40d1";
  "20.09".ap-east-1.hvm-ebs = "ami-0c42f97e5b1fda92f";
  "20.09".sa-east-1.hvm-ebs = "ami-021637976b094959d";




### Additional context
the issue is with   "20.09".eu-west-1.hvm-ebs = "ami-01a79d5ce435f4db3"; 

Note that i tried to deploy in us-east-1 with the same config and i was able to do that.


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297750
