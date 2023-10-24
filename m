From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/create-amis.sh: add more AWS regions
Date: Tue, 24 Oct 2023 05:26:52 +0000
Message-ID: <263075.patch.7ece7ecd1052@nixpkgs.nixlore.dev>
In-Reply-To: <263075@nixpkgs.nixlore.dev>
References: <263075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263075/commits/7ece7ecd105215ac8e3502d32c88961b67fc309a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/create-amis.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
index 0c1656efaf1c..9789f0f3e79e 100755
--- a/nixos/maintainers/scripts/ec2/create-amis.sh
+++ b/nixos/maintainers/scripts/ec2/create-amis.sh
@@ -35,16 +35,22 @@ var ${regions:=
          ap-northeast-2
          ap-northeast-3
          ap-south-1
+         ap-south-2
          ap-southeast-1
          ap-southeast-2
          ap-southeast-3
+         ap-southeast-4
          ca-central-1
          eu-central-1
+         eu-central-2
          eu-north-1
          eu-south-1
+         eu-south-2
          eu-west-1
          eu-west-2
          eu-west-3
+         il-central-1
+         me-central-1
          me-south-1
          sa-east-1
          us-east-1
